defmodule MajincafeWeb.Api.Cafe.RegisterJSON do

  alias Majincafe.Accounts.User
  alias Majincafe.Cafes.{Cafe, Staff}

  def show(%{user: user, cafe: cafe, staff: staff}) do
    # IO.inspect(user, label: "CLEANED USER")

    # clean_user = clean(user)
    # # IO.inspect(clean_user, label: "CLEANED USER")

    # clean_cafe = clean(cafe)
    # # IO.inspect(clean_cafe, label: "CLEANED CAFE")

    # clean_staff = clean(staff)
    # IO.inspect(clean_staff, label: "CLEANED STAFF")
    data(user, cafe, staff)
  end

  # defp clean(%_{} = struct) do
  #   struct
  #   |> Map.from_struct()
  #   |> clean()
  # end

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

  defp data(%User{} = user, %Cafe{} = cafe, %Staff{} = staff) do
  %{
    user: %{
      id: user.id,
      name: user.name,
      email: user.email,
      # inserted_at: user.inserted_at,
      # updated_at: user.updated_at
    },
    cafe: %{
      id: cafe.id,
      name: cafe.name,
      address: cafe.address,
      phone_number: cafe.phone_number,
      email: cafe.email,
      description: cafe.description,
      logo_url: cafe.logo_url,
      settings: %{
        theme: cafe.settings["theme"],
        menu_display: cafe.settings["menu_display"]
      },
      # inserted_at: cafe.inserted_at,
      # updated_at: cafe.updated_at
    },
    staff: %{
      id: staff.id,
      position: staff.position,
      shift_start: staff.shift_start,
      shift_end: staff.shift_end,
      # inserted_at: staff.inserted_at,
      # updated_at: cafe.updated_at
    }
  }
end

end
