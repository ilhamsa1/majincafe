defmodule Majincafe.Auth do
  @moduledoc """
  The Auth context.
  """
  import Ecto.Query, warn: false
  alias Majincafe.Repo
  alias Majincafe.Auth.OtpVerification

  def create_otp(attrs) do
    %OtpVerification{}
    |> OtpVerification.changeset(attrs)
    |> Repo.insert()
  end

  def get_otp_by_phone_and_code(phone_number, code) do
    OtpVerification
    |> where([o], o.phone_number == ^phone_number and o.otp_code == ^code)
    |> where([o], o.expires_at > ^DateTime.utc_now())
    |> Repo.one()
  end

  def mark_verified(%OtpVerification{} = otp) do
    otp
    |> Ecto.Changeset.change(verified: true)
    |> Repo.update()
  end
end
