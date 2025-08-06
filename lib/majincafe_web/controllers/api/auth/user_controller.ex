defmodule MajincafeWeb.Api.Auth.UserController do
  use MajincafeWeb, :controller

  alias Majincafe.Accounts
  alias Majincafe.Accounts.User

  action_fallback MajincafeWeb.FallbackController

  def index(conn, _params) do
    users = Accounts.list_users()
    render(conn, :index, users: users)
  end

  def create(conn, %{"user" => user_params}) do
    with {:ok, %User{} = user} <- Accounts.create_user(user_params) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", ~p"/api/users/#{user}")
      |> render(:show, user: user)
    end
  end

  def show(conn, %{"id" => id}) do
    user = Accounts.get_user!(id)
    render(conn, :show, user: user)
  end

  def update(conn, %{"id" => id, "user" => user_params}) do
    user = Accounts.get_user!(id)

    with {:ok, %User{} = user} <- Accounts.update_user(user, user_params) do
      render(conn, :show, user: user)
    end
  end

  def delete(conn, %{"id" => id}) do
    user = Accounts.get_user!(id)

    with {:ok, %User{}} <- Accounts.delete_user(user) do
      send_resp(conn, :no_content, "")
    end
  end

  def session(conn, _params) do
    # api_secret = System.get_env("JWT_SECRET_KEY") || "default_secret"
      # signer = Joken.Signer.create("HS256", api_secret)
      # IO.inspect(get_req_header(conn, "authorization"), label: "conXn")
    claims = conn.assigns[:claims]

    case Majincafe.Accounts.get_user_by_id(claims["sub"]) do
      %Majincafe.Accounts.User{} = user ->
        json(conn, %{
          message: "Session valid",
          user: %{id: user.id, email: user.email}
        })

      _ ->
        conn
        |> put_status(:unauthorized)
        |> json(%{error: "User not found"})
    end

    # with ["Bearer " <> token] <- get_req_header(conn, "authorization"),
    #   {:ok, claims} <- Majincafe.Signer.verify_and_validate(token, signer),
    #   %Majincafe.Accounts.User{} = user <- Accounts.get_user_by_id(claims["sub"]) do
    # conn
    #   |> put_status(:ok)
    #   |> json(%{
    #     message: "Session valid",
    #     user: %{id: user.id, email: user.email}
    #   })
    # else
    #   _ ->
    #     conn
    #     |> put_status(:unauthorized)
    #     |> json(%{error: "Invalid or expired token"})
    # end
  end
end
