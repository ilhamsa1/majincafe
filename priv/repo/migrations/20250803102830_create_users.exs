defmodule Majincafe.Repo.Migrations.CreateUsers do
  use Ecto.Migration

  def change do
    create table(:users) do
      add :name, :string
      add :email, :string
      add :phone_number, :string
      add :password, :string, null: false
      add :role, :string, null: false, default: "customer"
      add :is_active, :boolean, default: false, null: false
      add :deleted_at, :utc_datetime

      timestamps(type: :utc_datetime)
    end
  end
end
