defmodule Majincafe.Accounts.User do
  @moduledoc """
  The User context.
  """
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:id, UUIDv7.Type, autogenerate: true}
  @foreign_key_type UUIDv7.Type

  schema "users" do
    field :name, :string
    field :email, :string
    field :phone_number, :string
    field :password, :string
    field :role, :string
    field :is_active, :boolean, default: false
    field :deleted_at, :utc_datetime

    has_one :staff, Majincafe.Cafes.Staff

    timestamps(type: :utc_datetime)
  end

  # def registration_changeset(%User{} = user, attrs) do
  #   user
  #   |> cast(attrs, [:id, :email, :username, :password])
  #   |> validate_required([:id, :email, :username, :password])
  #   |> validate_format(:email, ~r/@/)
  #   |> validate_length(:password, min: 6)
  #   |> hash_password()
  # end

    @doc false
  def registration_changeset(user, attrs) do
    user
    |> cast(attrs, [:id, :email, :name, :password, :role])
    |> validate_required([:id, :email, :name, :password, :role])
    |> validate_format(:email, ~r/@/)
    |> validate_length(:password, min: 6)
    |> hash_password()
  end

  defp hash_password(changeset) do
    if password = get_change(changeset, :password) do
      hashed = Bcrypt.hash_pwd_salt(password)
      put_change(changeset, :password, hashed)
    else
      changeset
    end
  end

  @doc false
  def changeset(user, attrs) do
    user
    |> cast(attrs, [:name, :email, :phone_number, :password, :role, :deleted_at,])
    |> validate_required([:name, :email, :phone_number, :password, :role, :deleted_at,])
  end
end
