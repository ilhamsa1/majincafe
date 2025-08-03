defmodule MajincafeWeb.ChangesetView do
  # use PhnxWeb, :view

  def render("error.json", %{changeset: changeset}) do
    # Kirim balik error dalam format JSON yang enak dibaca
    %{errors: translate_errors(changeset)}
  end

  def translate_errors(changeset) do
    Ecto.Changeset.traverse_errors(changeset, fn {msg, opts} ->
      # Kamu bisa custom terjemahan error di sini, ini versi default-nya
      Enum.reduce(opts, msg, fn {key, value}, acc ->
        String.replace(acc, "%{#{key}}", to_string(value))
      end)
    end)
  end
end
