defmodule Majincafe.Cafes.Staff do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:id, UUIDv7.Type, autogenerate: true}
  @foreign_key_type UUIDv7.Type

  schema "staff" do
    field :position, :string
    field :shift_start, :time
    field :shift_end, :time
    field :is_active, :boolean, default: true

    belongs_to :cafe, Majincafe.Cafes.Cafe, type: :binary_id
    belongs_to :user, Majincafe.Accounts.User, type: :binary_id

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(staff, attrs) do
    staff
    |> cast(attrs, [:position, :shift_start, :shift_end, :is_active, :cafe_id, :user_id])
    |> validate_required([:position, :cafe_id, :user_id])
  end
end
