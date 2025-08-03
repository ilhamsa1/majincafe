defmodule MajincafeWeb.FallbackController do
  use MajincafeWeb, :controller

  alias Ecto.{Changeset, ConstraintError}

  # Handle validation error dari Changeset
  def call(conn, {:error, %Changeset{} = changeset}) do
    conn
    |> put_status(:unprocessable_entity)
    |> json(%{
      message: "Validation failed",
      errors: Changeset.traverse_errors(changeset, fn {msg, opts} ->
        Enum.reduce(opts, msg, fn {key, val}, acc ->
          String.replace(acc, "%{#{key}}", to_string(val))
        end)
      end)
    })
  end

  # Handle constraint error (misalnya duplicate entry, FK constraint, dsb.)
  def call(conn, {:error, %ConstraintError{} = error}) do
    status = Plug.Exception.status(error)
    conn
    |> put_status(status)
    |> json(%{
      message: "Constraint error",
      type: error.constraint,
      field: error.message,
      error: error.message
    })
  end

  # Catch-all handler (biar error aneh-aneh gak meledak)
  def call(conn, {:error, reason}) do
    conn
    |> put_status(:internal_server_error)
    |> json(%{
      message: "Unexpected error",
      error: inspect(reason)
    })
  end
end
