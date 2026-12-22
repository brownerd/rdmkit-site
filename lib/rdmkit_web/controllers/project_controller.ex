defmodule RdmkitWeb.ProjectController do
  use RdmkitWeb, :controller

  # online entries only: an offline or missing slug is a 404
  def show(conn, %{"slug" => slug}) do
    conn
    |> put_view(html: RdmkitWeb.ProjectHTML)
    |> render(:show, layout: false, page: Rdmkit.Projects.get_online!(slug))
  end
end
