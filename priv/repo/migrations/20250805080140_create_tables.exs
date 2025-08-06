defmodule Majincafe.Repo.Migrations.CreateTable do
  use Ecto.Migration

  def change do
    create table(:tables) do
      add :table_number, :string, null: false
      add :capacity, :integer, null: false
      add :qr_code, :string
      add :is_active, :boolean, default: true
      add :status, :string, default: "available"
      add :location, :string
      add :last_cleaned, :naive_datetime
      add :last_cleaned_by, :string
      add :deleted_at, :utc_datetime

      add :cafe_id, references(:cafes, type: :binary_id, on_delete: :delete_all), null: false
      add :staff_id, references(:staff, type: :binary_id, on_delete: :delete_all)

      timestamps(type: :utc_datetime)

    end
    create index(:tables, [:cafe_id])
    create index(:tables, [:status])
    create unique_index(:tables, [:table_number, :cafe_id])
  end
end
