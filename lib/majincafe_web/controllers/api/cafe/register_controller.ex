
defmodule MajincafeWeb.Api.Cafe.RegisterController do
  use MajincafeWeb, :controller

  alias Majincafe.Accounts.User
  alias Majincafe.Cafes.{Cafe, Staff}
  alias Majincafe.Repo
  # import MajincafeWeb.Gettext

  action_fallback MajincafeWeb.FallbackController

  def register(conn, %{
        "user" => user_params,
        "cafe" => cafe_params,
      }) do
    Repo.transaction(fn ->
      with {:ok, user} <- create_owner(user_params),
           {:ok, cafe} <- create_cafe(cafe_params),
           {:ok, staff} <- create_staff_owner(user.id, cafe.id) do
        %{user: user, cafe: cafe, staff: staff}
      else
        {:error, changeset} ->
          Repo.rollback(changeset)
      end
    end)
    |> case do
      {:ok, result} ->
        conn
        |> put_status(:created)
        |> put_view(MajincafeWeb.Api.Cafe.RegisterJSON)
        |> render(:show, result)

      {:error, %Ecto.Changeset{} = changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{
          status: "error",
          errors: Ecto.Changeset.traverse_errors(changeset, &translate_error/1)
        })
    end
  end

  defp create_owner(params) do
    # Sesuaikan dengan module dan logic hashnya
    params =
      params
      |> Map.put("id", UUIDv7.generate())
      |> Map.put("role", "owner")

    %User{}
    |> User.registration_changeset(params)
    |> Repo.insert()
  end

  defp create_cafe(params) do
    slug =
      params["name"]
      |> String.downcase()
      |> String.replace(~r/[^\w\s-]/u, "")
      |> String.replace(~r/\s+/, "-")

    params =
      params
      |> Map.put("id", UUIDv7.generate())
      |> Map.put("slug", slug)

    %Cafe{}
    |> Cafe.changeset(params)
    |> Repo.insert()
  end

  defp create_staff_owner(user_id, cafe_id) do
    params = %{
    "user_id" => user_id,
    "cafe_id" => cafe_id,
    "is_active" => true,
    "position" => "owner",
    "shift_start" => "08:00:00",
    "shift_end" => "17:00:00"
  }

    %Staff{}
    |> Staff.changeset(params)
    |> Repo.insert()
  end

  # # defp clean(%_{} = struct), do: Map.drop(struct |> Map.from_struct(), [:__meta__, :__struct__])

  # defp clean(data) when is_map(data) do
  #   data
  #   |> Enum.map(fn
  #     {k, %Ecto.Association.NotLoaded{}} -> {k, nil}
  #     {k, %_{} = struct} -> {k, clean(Map.from_struct(struct))}
  #     {k, v} when is_map(v) -> {k, clean(v)}
  #     {k, v} when is_list(v) -> {k, Enum.map(v, &clean/1)}
  #     {k, v} -> {k, v}
  #   end)
  #   |> Enum.into(%{})
  # end

  # defp clean(data) when is_list(data), do: Enum.map(data, &clean/1)
  # defp clean(data), do: data

  def translate_error({msg, opts}) do
    # Format human readable error
    # Misal: "can't be blank"
    Gettext.dgettext(MajincafeWeb.Gettext, "errors", msg, opts)
  end
end
