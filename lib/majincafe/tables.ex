defmodule Majincafe.Tables do
  import Ecto.Query, warn: false
  # alias Majincafe.Repo
  alias Majincafe.Cafes.Table
  alias Majincafe.Repo

  # @spec list_tables(map) ::
  #         {:ok, {[Table.t()], Flop.Meta.t()}} | {:error, Flop.Meta.t()}
  def list_tables(params \\ %{}) do
    Flop.validate_and_run(Table, params, for: Table)
  end

  def create_table(attrs \\ %{}) do
    %Table{}
    |> Table.changeset(attrs)
    |> Repo.insert()
  end
end
