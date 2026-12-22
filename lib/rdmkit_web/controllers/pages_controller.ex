defmodule RdmkitWeb.PagesController do
  use RdmkitWeb, :controller

  # online pages only: an offline or missing slug is a 404
  def show(conn, %{"slug" => slug}) do
    conn
    |> put_view(html: RdmkitWeb.PagesHTML)
    |> render(:show, layout: false, page: Rdmkit.Pages.get_online!(slug))
  end
end
