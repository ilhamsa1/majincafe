defmodule Majincafe.Cafes.Table do
  use Ecto.Schema

  import Ecto.Changeset

  @primary_key {:id, UUIDv7.Type, autogenerate: true}
  @foreign_key_type UUIDv7.Type

  @derive {
    Flop.Schema,
    filterable: [:cafe_id, :table_number, :status, :location, :is_active, :deleted_at],
    sortable: [:table_number, :capacity, :inserted_at],
    default_limit: 10,
    max_limit: 50
  }

  schema "tables" do
    field :table_number, :string
    field :capacity, :integer
    field :qr_code, :string
    field :is_active, :boolean, default: true
    field :status, :string, default: "available"
    field :location, :string
    field :last_cleaned, :naive_datetime
    field :last_cleaned_by, :string
    field :deleted_at, :utc_datetime

    belongs_to :cafe, Majincafe.Cafes.Cafe, type: :binary_id
    belongs_to :staff, Majincafe.Cafes.Staff, type: :binary_id

    timestamps(type: :utc_datetime)
  end

@status_values ~w(available occupied reserved cleaning unavailable)


  @doc false
  def changeset(table, attrs) do
    table
    |> cast(attrs, [
      :table_number,
      :capacity,
      :cafe_id,
      :staff_id,
      :location,
      :status,
      :last_cleaned,
      :last_cleaned_by,
      :is_active,
      :deleted_at
    ])
    |> validate_required([:table_number, :capacity, :cafe_id])
    |> validate_inclusion(:status, @status_values)
    |> unique_constraint([:table_number, :cafe_id])
    |> put_qr_code()
  end


  defp put_qr_code(changeset) do
    case {get_field(changeset, :cafe_id), get_field(changeset, :table_number)} do
      {nil, _} -> changeset
      {_, nil} -> changeset
      {cafe_id, table_number} ->
        qr_string = "majincafe://#{cafe_id}/table/#{table_number}"
        put_change(changeset, :qr_code, qr_string)
    end
  end
end
