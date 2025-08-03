defmodule Majincafe.Repo.Migrations.CreateStaff do
  use Ecto.Migration

  def change do
    create table(:staff) do
      add :position, :string, null: false
      add :shift_start, :time
      add :shift_end, :time
      add :is_active, :boolean, default: true
      add :deleted_at, :utc_datetime

      add :cafe_id, references(:cafes, type: :binary_id, on_delete: :delete_all), null: false
      add :user_id, references(:users, type: :binary_id, on_delete: :delete_all), null: false

      timestamps(type: :utc_datetime)
    end

    create index(:staff, [:cafe_id])
    create index(:staff, [:user_id])
    create unique_index(:staff, [:cafe_id, :user_id])
  end
end
