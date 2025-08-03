defmodule Majincafe.Repo.Migrations.CreateCafes do
  use Ecto.Migration

  def change do
    create table(:cafes) do
      add :name, :string, null: false
      add :slug, :string, null: false
      add :address, :text
      add :phone_number, :string
      add :email, :string
      add :logo_url, :string, size: 500
      add :theme_color, :string, size: 7, default: "#F59E0B"
      add :domain, :string
      add :settings, :map, default: %{}
      add :is_active, :boolean, default: true
      add :description, :text
      add :deleted_at, :utc_datetime

      timestamps(type: :utc_datetime)
    end

    create unique_index(:cafes, [:email])
    create index(:cafes, [:is_active])
  end
end
