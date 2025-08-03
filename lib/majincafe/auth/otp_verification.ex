defmodule Majincafe.Auth.OtpVerification do
  @moduledoc """
  The OTP verification context.
  """
  use Ecto.Schema
  import Ecto.Changeset

  # @primary_key {:id, :binary_id, autogenerate: true}
  @primary_key {:id, UUIDv7.Type, autogenerate: true}
  @foreign_key_type UUIDv7.Type

  schema "otp_verifications" do
    field :phone_number, :string
    field :otp_code, :string
    field :verified, :boolean, default: false
    field :expires_at, :utc_datetime

    timestamps(type: :utc_datetime)
  end

  def changeset(otp, attrs) do
    otp
    |> cast(attrs, [:phone_number, :otp_code, :verified, :expires_at])
    |> validate_required([:phone_number, :otp_code, :expires_at])
  end
end
