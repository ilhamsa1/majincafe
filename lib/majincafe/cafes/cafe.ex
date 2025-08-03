defmodule Majincafe.Cafes.Cafe do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:id, UUIDv7.Type, autogenerate: true}
  @foreign_key_type UUIDv7.Type

  schema "cafes" do
    field :name, :string
    field :slug, :string
    field :address, :string
    field :phone_number, :string
    field :email, :string
    field :description, :string
    field :logo_url, :string
    field :is_active, :boolean, default: true
    field :settings, :map, default: %{}
    field :theme_color, :string, default: "#F59E0B"
    field :domain, :string
    field :deleted_at, :utc_datetime

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(cafe, attrs) do
    cafe
    |> cast(attrs, [:name, :slug, :address, :phone_number, :email, :description, :logo_url, :is_active, :settings])
    |> validate_required([:name])
    |> unique_constraint(:email, message: "This email is already registered to a cafe.")
  end
end
