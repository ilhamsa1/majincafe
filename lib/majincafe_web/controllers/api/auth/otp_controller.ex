defmodule MajincafeWeb.Api.Auth.OtpController do
  use MajincafeWeb, :controller
  alias Majincafe.Auth
  # alias Majincafe.Auth.OtpVerification

  def request(conn, %{"phone_number" => phone_number}) do
    otp_code = :rand.uniform(899_999) + 100_000 |> Integer.to_string()
    expires_at = DateTime.add(DateTime.utc_now(), 300, :second)

    # Send via your SMS/WA provider here (mock or real)
    # send_sms(phone_number, otp_code)

    case Auth.create_otp(%{
           phone_number: phone_number,
           otp_code: otp_code,
           expires_at: expires_at
         }) do
      {:ok, _otp} ->
        json(conn, %{message: "OTP sent successfully"})

      {:error, changeset} ->
        conn
        |> put_status(:unprocessable_entity)
        |> json(%{error: changeset})
    end
  end

  def verify(conn, %{"phone_number" => phone_number, "otp_code" => otp_code}) do
    case Auth.get_otp_by_phone_and_code(phone_number, otp_code) do
      nil ->
        conn
        |> put_status(:unauthorized)
        |> json(%{error: "Invalid or expired OTP"})

      otp ->
        {:ok, _updated} = Auth.mark_verified(otp)
        json(conn, %{message: "OTP verified"})
    end
  end
end
