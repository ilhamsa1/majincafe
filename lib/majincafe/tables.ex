defmodule Majincafe.Tables do
  import Ecto.Query, warn: false
  alias Majincafe.Cafes.Table
  alias Majincafe.Repo

  def list_tables(params \\ %{}) do
    params =
      # https://hexdocs.pm/flop/Flop.Filter.html
      Map.update(params, "filters", [
        %{"field" => "deleted_at", "op" => :empty, "value" => true}
      ], fn filters ->
        [%{"field" => "deleted_at", "op" => :empty, "value" => true} | filters]
      end)

    Flop.validate_and_run(Table, params, for: Table)
  end

  def create_table(attrs \\ %{}) do
    %Table{}
    |> Table.changeset(attrs)
    |> Repo.insert()
  end

 def get_table_by_id_and_cafe(id, cafe_id) do
    Table
    |> where([t], t.id == ^id and t.cafe_id == ^cafe_id and is_nil(t.deleted_at))
    |> Repo.one()

  end

  def update_table(%Table{} = table, attrs) do
    table
    |> Table.changeset(attrs)
    |> Repo.update()
  end

  def soft_delete_table(id) do
    case Repo.get(Table, id) do
      nil -> {:error, :not_found}
      table ->
        table
        |> Ecto.Changeset.change(deleted_at: DateTime.utc_now() |> DateTime.truncate(:second))
        |> Repo.update()
    end
  end
end
