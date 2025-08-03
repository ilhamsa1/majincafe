defmodule Majincafe.Repo.Migrations.CreateOtpVerification do
  use Ecto.Migration

  def change do
     create table(:otp_verifications, primary_key: false) do
      add :id, :binary_id, primary_key: true
      add :phone_number, :string, null: false
      add :otp_code, :string, null: false
      add :verified, :boolean, default: false
      add :expires_at, :utc_datetime, null: false

      timestamps(type: :utc_datetime)
    end

    create index(:otp_verifications, [:phone_number])
    create index(:otp_verifications, [:otp_code])
  end
end
