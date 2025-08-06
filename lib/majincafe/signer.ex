defmodule Majincafe.Signer do
  @moduledoc false
  use Joken.Config

  def generate_token(_path, user) do
    api_secret = System.get_env("JWT_SECRET_KEY") || "default_secret"
    secret =
      case Base.decode64(api_secret) do
        {:ok, decoded} -> decoded
        _ -> api_secret
      end

    claims = %{
      # "uri" => path,
      "nonce" => UUIDv7.generate(),
      "iat" => Joken.current_time(),
      "exp" => Joken.current_time() + 60 * 60, # 1 hour from now
      "sub" => user.id,
      "bodyHash" => sha256(Jason.encode!(%{
        id: user.id,
        email: user.email,
        phone_number: user.phone_number,
        role: user.role
      }))
    }

    signer = Joken.Signer.create("HS256", secret)

    token = Majincafe.Token.generate_and_sign!(claims, signer)
    token
  end

  def generate_refresh_token(user) do
    api_secret = System.get_env("JWT_REFRESH_SECRET_KEY") || "default_refresh"

    secret =
      case Base.decode64(api_secret) do
        {:ok, decoded} -> decoded
        _ -> api_secret
      end

    claims = %{
      "sub" => user.id,
      "iat" => Joken.current_time(),
      "exp" => Joken.current_time() + 60 * 60 * 24 * 7, # 7 days
      "type" => "refresh"
    }

    signer = Joken.Signer.create("HS256", secret)
    token = Majincafe.Token.generate_and_sign!(claims, signer)
    token
  end

  # def generate_token(user) do
  #   signer = Joken.Signer.create("HS256", @secret)

  #   claims = %{
  #     "sub" => user.id,
  #     "email" => user.email,
  #     "iat" => Joken.current_time(),
  #     "exp" => Joken.current_time() + 3600  # 1 jam
  #   }

  #   Majincafe.Token.generate_and_sign!(claims, signer)
  # end

  def verify_token(token) do
    api_secret = System.get_env("JWT_SECRET_KEY") || "default_secret"

    token
    |> JOSE.JWT.verify_strict(api_secret, ["HS256"])
    |> case do
      {true, jwt, _} -> {:ok, jwt.fields}
      _ -> {:error, :invalid_token}
    end
  end

  def valid_refresh_token?(token, user_id) do
    api_secret = System.get_env("JWT_REFRESH_SECRET_KEY") || "default_refresh"
    signer = Joken.Signer.create("HS256", api_secret)

    case Majincafe.Token.verify_and_validate(token, signer) do
      {:ok, %{"sub" => ^user_id, "type" => "refresh"}} -> true
      _ -> false
    end
  end

  defp sha256(content) when is_map(content) do
    content
    |> Jason.encode!()
    |> sha256()
  end

  defp sha256(content) when is_binary(content) do
    :crypto.hash(:sha256, content)
    |> Base.encode16(case: :lower)
  end
end
