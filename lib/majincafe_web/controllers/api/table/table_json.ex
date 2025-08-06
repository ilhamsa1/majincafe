defmodule MajincafeWeb.Api.Table.TableJson do
  alias Majincafe.Cafes.Table

  def index(tables) do
    for(table <- tables, do: data(table))
  end

  def data(%Table{} = table) do
    %{
      id: table.id,
      table_number: table.table_number,
      capacity: table.capacity,
      qr_code: table.qr_code,
      is_active: table.is_active,
      status: table.status,
      location: table.location,
      last_cleaned: table.last_cleaned,
      last_cleaned_by: table.last_cleaned_by,
      inserted_at: table.inserted_at,
      deleted_at: table.deleted_at
    }
  end
end
