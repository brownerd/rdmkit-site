defmodule RdmkitWeb.AuthorController do
  use RdmkitWeb, :controller

  # online entries only: an offline or missing slug is a 404
  def show(conn, %{"slug" => slug}) do
    conn
    |> put_view(html: RdmkitWeb.AuthorHTML)
    |> render(:show, layout: false, page: Rdmkit.Authors.get_online!(slug))
  end
end
