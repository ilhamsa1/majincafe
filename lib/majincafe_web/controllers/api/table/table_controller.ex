defmodule MajincafeWeb.Api.Table.TableController do
  use MajincafeWeb, :controller

  alias Majincafe.Tables
  alias MajincafeWeb.Api.Table.TableJson

	action_fallback MajincafeWeb.FallbackController

  def index(conn, params) do
		cafe_id = conn.assigns.current_user.staff.cafe_id

		params = Map.update(params, "filters", [%{"field" => "cafe_id", "op" => "==", "value" => cafe_id}], fn filters ->
			[%{"field" => "cafe_id", "op" => "==", "value" => cafe_id} | filters]
		end)

    case Tables.list_tables(params) do
      {:ok, {tables, meta}} ->
        conn
        |> put_status(:ok)
        |> json(%{
          data: Enum.map(tables, &TableJson.data/1),
          meta: %{
            page_size: meta.page_size,
						current_offset: meta.current_offset,
						current_page: meta.current_page,
						total_count: meta.total_count,
						has_next_page: meta.has_next_page?,
						has_previous_page: meta.has_previous_page?
						}
					})

      {:error, meta} ->
        conn
        |> put_status(:bad_request)
        |> json(%{
          error: "Invalid parameters",
          meta: meta
        })
    end
  end


	def create(conn, params) do
		cafe_id = conn.assigns.current_user.staff.cafe_id
		params = Map.put(params, "cafe_id", cafe_id)

		case Tables.create_table(params) do
			{:ok, table} ->
				conn
				|> put_status(:created)
				|> json(%{
					message: "Table created successfully",
					data: TableJson.data(table)
				})

			{:error, changeset} ->
				conn
				|> put_status(:unprocessable_entity)
				|> json(%{
					message: "Failed to create table",
					errors: Ecto.Changeset.traverse_errors(changeset, fn {msg, opts} ->
						Enum.reduce(opts, msg, fn {key, value}, acc ->
							String.replace(acc, "%{#{key}}", to_string(value))
						end)
					end)
				})
		end
	end

	def update(conn, %{"id" => id} = params) do
		cafe_id = conn.assigns.current_user.staff.cafe_id

		case Tables.get_table_by_id_and_cafe(id, cafe_id) do
			nil ->
				conn
				|> put_status(:not_found)
				|> json(%{message: "Table not found"})

			table ->
				case Tables.update_table(table, params) do
					{:ok, updated_table} ->
						conn
						|> put_status(:ok)
						|> json(%{
							message: "Table updated successfully",
							data: TableJson.data(updated_table)
						})

					{:error, changeset} ->
						conn
						|> put_status(:unprocessable_entity)
						|> json(%{
							message: "Failed to update table",
							errors: Ecto.Changeset.traverse_errors(changeset, fn {msg, opts} ->
								Enum.reduce(opts, msg, fn {key, value}, acc ->
									String.replace(acc, "%{#{key}}", to_string(value))
								end)
							end)
						})
				end
		end
	end

	def delete(conn, %{"id" => id}) do
		current_cafe_id = conn.assigns.current_user.staff.cafe_id

		case Tables.get_table_by_id_and_cafe(id, current_cafe_id) do
			nil ->
				conn
				|> put_status(:not_found)
				|> json(%{error: "Table not found or access denied"})

				table ->
				case Tables.soft_delete_table(table.id) do
					{:ok, _updated} ->
						conn
						|> put_status(:ok)
						|> json(%{message: "Table deleted successfully"})

					{:error, changeset} ->
						conn
						|> put_status(:unprocessable_entity)
						|> json(%{
							message: "Failed to delete table",
							errors: Ecto.Changeset.traverse_errors(changeset, fn {msg, opts} ->
								Enum.reduce(opts, msg, fn {key, value}, acc ->
									String.replace(acc, "%{#{key}}", to_string(value))
								end)
							end)
						})
				end
		end
	end

end
